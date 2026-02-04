require "test_helper"

class BillsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @bill = bills(:one)
  end

  test "should get index" do
    get bills_url
    assert_response :success
  end

  test "should get new" do
    get new_bill_url
    assert_response :success
  end

  test "should create bill" do
    assert_difference("Bill.count") do
      post bills_url, params: { bill: { account_id_id: @bill.account_id_id, amount: @bill.amount, bill_type_id_id: @bill.bill_type_id_id, due_date_of_month: @bill.due_date_of_month, end_date: @bill.end_date, frequency: @bill.frequency, is_active: @bill.is_active, is_auto_debit: @bill.is_auto_debit, name: @bill.name, start_date: @bill.start_date } }
    end

    assert_redirected_to bill_url(Bill.last)
  end

  test "should show bill" do
    get bill_url(@bill)
    assert_response :success
  end

  test "should get edit" do
    get edit_bill_url(@bill)
    assert_response :success
  end

  test "should update bill" do
    patch bill_url(@bill), params: { bill: { account_id_id: @bill.account_id_id, amount: @bill.amount, bill_type_id_id: @bill.bill_type_id_id, due_date_of_month: @bill.due_date_of_month, end_date: @bill.end_date, frequency: @bill.frequency, is_active: @bill.is_active, is_auto_debit: @bill.is_auto_debit, name: @bill.name, start_date: @bill.start_date } }
    assert_redirected_to bill_url(@bill)
  end

  test "should destroy bill" do
    assert_difference("Bill.count", -1) do
      delete bill_url(@bill)
    end

    assert_redirected_to bills_url
  end
end
